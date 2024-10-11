From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] niri: refactor & cleanup
Date: Fri, 11 Oct 2024 23:57:45 +0000
Message-ID: <347232.rc1797501070@nixpkgs.nixlore.dev>
In-Reply-To: <347232.rc1792119142@nixpkgs.nixlore.dev>
References: <347232@nixpkgs.nixlore.dev> <347232.rc1792119142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347232#discussion_r1797501070
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -38,56 +47,76 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    install -Dm0644 resources/niri.desktop -t $out/share/wayland-sessions
> -    install -Dm0644 resources/niri-portals.conf -t $out/share/xdg-desktop-portal
> -    install -Dm0644 resources/niri{-shutdown.target,.service} -t $out/share/systemd/user
> -  '';
> +  env = {
> +    # Force linking with libEGL and libwayland-client
> +    # so they can be discovered by `dlopen()`
> +    RUSTFLAGS = toString (

> This is [well documented](https://nix.dev/manual/nix/2.24/language/builtins#builtins-toString).

I don't agree that this makes it okay. One line down you'll also see that `false` and `null` map to the same string value, and `true -> "1"`, which i also think is unintuitive along with the quirks of [passing a path to it](https://github.com/NixOS/nix/issues/7338). Language design mistakes happen, [Nix has a history of them](https://nix.dev/guides/best-practices), and they're hard to meaningfully change or deprecate, but this doesn't mean we should rely on their behaviour and pretend like that's obvious. To be clear, the issue isn't that this is an obscure undocumented quirk of Nix, it's that i don't hesitate to even call it a quirk, because what `toString` means in this context is not very obvious, and i had to look up what it even means to know what it did here.

> [...] reimplement the functionality of `toString` [...], as that would be a lot more unintuitive

unintuitive? to read `builtins.concatStringsSep " "` over `toString`?

it's also not reimplementing anything, it's just... calling a different builtin.

> `toString` of an list shouldn't be unintuitive, that's how `buildInputs`, `checkInputs`.... and others work.

No? These take lists. You don't have to call `toString` on them. If `mkDerivation` uses `toString` to concatenate them under the hood that's their problem, but this behaviour of `toString` is not obvious just from how these other things work, because you aren't expected to concatenate the lists or know what format they should be concatenated in.

> I guess the real question probably is, whether we really want to go into this discussion, [...]

lol too late

> I'm a bit confused as to why this would be a blocker?

I guess i didn't mean to make this a Blocker™. Like, i don't really care *that much* and this is a trivial change with zero real effect. I didn't mean to start some discussion about this, because i genuinely thought this was a very unobjectionable suggestion, but it seems i had misjudged the case. Without this suggestion, everything still works and behaves identically, so whatever, go ahead and merge it, the actual package is fine.

> If anyone believes there are problems with <the practice of using `toString` to space-concat lists> and would like to discuss it, [...]

I do think there are problems with it, but honestly i don't care enough to drive much more meaningful discussion about the issue other than the single paragraph i posted at the start of this comment. There's *a lot* of stuff that bugs me about Nix, and this behaviour of `toString` is just a tiny drop in that ocean which ultimately matters very little.
