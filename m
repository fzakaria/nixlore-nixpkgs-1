From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] {folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman}: 2024.03.11.00 -> 2024.11.18.00, refactor
Date: Fri, 15 Nov 2024 17:10:27 +0000
Message-ID: <356219.rc1844195893@nixpkgs.nixlore.dev>
In-Reply-To: <356219.patch.01eddf68ddef@nixpkgs.nixlore.dev>
References: <356219@nixpkgs.nixlore.dev> <356219.patch.01eddf68ddef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356219#discussion_r1844195893
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    runHook preCheck
> +
> +    ctest -j $NIX_BUILD_CORES --output-on-failure ${
> +      lib.optionalString stdenv.hostPlatform.isLinux (
> +        lib.escapeShellArgs [
> +          "--exclude-regex"
> +          (lib.concatMapStringsSep "|" (test: "^${lib.escapeRegex test}$") [
> +            "*/QuicClientTransportIntegrationTest.NetworkTest/*"

this look like globs and not a regex.
