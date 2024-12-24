From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Tue, 24 Dec 2024 18:16:20 +0000
Message-ID: <348390.rc1896907383@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1896189136@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1896189136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1896907383
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnspy/wrapper.nix b/pkgs/by-name/dn/dnspy/wrapper.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +    passthru = {
> +      unwrapped = dnspy;
> +
> +      updateScript = writeShellScript "update-dnspy" ''
> +        ${lib.getExe nix-update} "dnspy.unwrapped"
> +        "$(nix-build -A "$UPDATE_NIX_ATTR_PATH.unwrapped.fetch-deps" --no-out-link)"
> +      '';

take a look at `tone.updateScript`:

```
#!/usr/bin/env nix-shell
#!nix-shell --pure -i bash -p bash nix nix-update git cacert
set -eo pipefail

prev_version=$(nix eval --raw -f. tone.version)
nix-update tone
[[ $(nix eval --raw -f. tone.version) == "$prev_version" ]] ||
  "$(nix-build . -A tone.fetch-deps --no-out-link)"
````

I think it's important not to run fetch-deps unconditionally.
