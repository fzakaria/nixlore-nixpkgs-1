From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapFirefox: make `makeWrapperArgs` overridable
Date: Sun, 19 Jan 2025 17:56:34 +0000
Message-ID: <374270.rc1921603497@nixpkgs.nixlore.dev>
In-Reply-To: <374270.rc1921560967@nixpkgs.nixlore.dev>
References: <374270@nixpkgs.nixlore.dev> <374270.rc1921560967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374270#discussion_r1921603497
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -245,6 +246,62 @@ let
> [...]
> +
> +      ] ++ lib.optionals (!hasMozSystemDirPatch && allNativeMessagingHosts != [ ]) [
> +        "--run"
> +        ''mkdir -p ''${MOZ_HOME:-~/.mozilla}/native-messaging-hosts''
> +
> +      ] ++ lib.optionals (!hasMozSystemDirPatch) (lib.concatMap (ext: [
> +        "--run"
> +        ''ln -sfLt ''${MOZ_HOME:-~/.mozilla}/native-messaging-hosts ${ext}/lib/mozilla/native-messaging-hosts/*''

I located the error. It's not the specification of the `makeWrapperArgs` elements (which I checked carefully to ensure evaluation equivalence), but I forgot to quote the Bash array `${makeWrapperArgs[@]}`. Sorry for the trouble, and thank you for telling me!
