From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Sat, 26 Apr 2025 11:57:27 +0000
Message-ID: <397316.rc2061269753@nixpkgs.nixlore.dev>
In-Reply-To: <397316.patch.d1e920fc3778@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.patch.d1e920fc3778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2061269753
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -7,6 +7,27 @@
> [...]
> +  # TODO: follow RFC 42, but we need a libconfuse format first:
> +  #       https://github.com/NixOS/nixpkgs/issues/401565
> +  # Arrays in `libconfuse` look like this: {"Life", "Universe", "Everything"}
> +  # See https://www.nongnu.org/confuse/tutorial-html/ar01s03.html.
> +  #
> +  # Note: We're using `builtins.toJSON` to escape strings, but JSON strings
> +  # don't have exactly the same semantics as libconfuse strings. For example,
> +  # "${F}" gets treated as an env var reference, see above issue for details.

Good to note whether `toJSON` is an imperfect solution :+1:

---

That said; I'm not sure I follow why `"${F}"` is incorrect. My understanding is a) `toJSON` shouldn't have any effect on that and b) env vars would be resolved at runtime (i.e., by libconfuse, not by nix).

Or are you saying that env-var references should be _un_quoted? If so, I wonder if the best way to do this is to a) serialise nix strings as quoted libconfuse strings (current behaviour) but also b) offer ways to "break out" of that behaviour; e.g., something similar to the `mkRaw` used in other `pkgs.formats` and/or something similar to `placeholder` that allows embedding env-var references within strings.

Maybe we should treat this as a form of concatenation (`[ substr env-var substr ]`) and provide a combo of `mkStrConcat`, `mkEnv`, and/or `mkRaw`: `mkStrConcat [ "foo" (mkEnv "F") "bar" ]` => `"foo"${F}"bar"`?

Although based on [this quote](https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2061066206), I may be misinterpreting:

> The way to represent this in libconfuse is either `'${F}'` or `"\${F}"`.

If we need additional escaping, that may be possible with [`lib.strings.escape`](https://noogle.dev/f/lib/strings/escape).

---

Above ideas aren't in scope here, of course. Just trying to understand the domain and how we might approach #401565.

---

If I've understood correctly, maybe the wording of the comment could be clarified as:

```suggestion
  # Note: We're using `builtins.toJSON` to escape strings, but JSON strings
  # don't have exactly the same semantics as libconfuse strings. For example,
  # it is not possible to reference env vars within a quoted string,
  # so libconfuse allows concatenating strings like `"foo"${F}"bar"`.
```
?
