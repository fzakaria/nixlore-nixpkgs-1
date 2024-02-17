From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3proxy: init
Date: Sat, 17 Feb 2024 17:27:33 +0000
Message-ID: <267421.rc1493373342@nixpkgs.nixlore.dev>
In-Reply-To: <267421.patch.6add9650436e@nixpkgs.nixlore.dev>
References: <267421@nixpkgs.nixlore.dev> <267421.patch.6add9650436e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267421#discussion_r1493373342
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s3/s3proxy/package.nix b/pkgs/by-name/s3/s3proxy/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +let
> +  pname = "s3proxy";
> +in
> +maven.buildMavenPackage {
> +  inherit pname version mvnHash;
> +
> +  src = fetchFromGitHub {
> +    inherit hash;

```suggestion
}:
maven.buildMavenPackage {
  pname = "s3proxy";
  version = "2.1.0";
  mvnHash = "sha256-85mE/pZ0DXkzOKvTAqBXGatAt8gc4VPRCxmEyIlyVGI=";

  src = fetchFromGitHub {
    hash = "sha256-GhZPvo8wlXInHwg8rSmpwMMkZVw5SMpnZyKqFUYLbrE=";
```
