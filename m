From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickshell: init at 0.1.0
Date: Fri, 13 Jun 2025 02:28:10 +0000
Message-ID: <416311.rc2144087084@nixpkgs.nixlore.dev>
In-Reply-To: <416311.patch.4baddbebedb1@nixpkgs.nixlore.dev>
References: <416311@nixpkgs.nixlore.dev> <416311.patch.4baddbebedb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416311#discussion_r2144087084
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quickshell/package.nix b/pkgs/by-name/qu/quickshell/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "quickshell";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "quickshell-mirror";
> +    repo = "quickshell";
> +    tag = "v${version}";

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "quickshell";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "quickshell-mirror";
    repo = "quickshell";
    tag = "v${finalAttrs.version}";
```
