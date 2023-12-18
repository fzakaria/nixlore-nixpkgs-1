From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gen6dns: fix cross compilation
Date: Mon, 18 Dec 2023 15:13:59 +0000
Message-ID: <275082.rc1430288757@nixpkgs.nixlore.dev>
In-Reply-To: <275082.patch.0f0bfa834416@nixpkgs.nixlore.dev>
References: <275082@nixpkgs.nixlore.dev> <275082.patch.0f0bfa834416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275082#discussion_r1430288757
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gen6dns/default.nix b/pkgs/tools/networking/gen6dns/default.nix
> @@ -19,6 +19,10 @@ stdenv.mkDerivation rec {
>      installManPage gen6dns.1
>    '';
>  
> +  configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [

```suggestion
  configureFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
```
