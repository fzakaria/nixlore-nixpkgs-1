From: "MaienM" <MaienM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.kubernetes.addons.dns: Pulls amd64 image on aarch64/arm64
Date: Fri, 09 May 2025 08:40:09 +0000
Message-ID: <398895.c2865683502@nixpkgs.nixlore.dev>
In-Reply-To: <398895@nixpkgs.nixlore.dev>
References: <398895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398895#issuecomment-2865683502
X-GitHub-Login: MaienM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same issue a while ago and implemented a workaround where I specify the architecture while pulling and adjust the expected hash based on this (as they will be different images). I've been using this for a few months now on both `x86_64-linux` and `aarch64-linux` machines:

```nix
services.kubernetes.addons.dns.coredns = {
  imageName = "coredns/coredns";
  imageDigest = "sha256:a0ead06651cf580044aeb0a0feba63591858fb2e43ade8c9dea45a6a89ae7e5e";
  finalImageTag = "1.10.1";
  arch = pkgs.go.GOARCH;
  hash =
    if pkgs.go.GOARCH == "amd64" then
      "sha256-wYMJV/rtUDQXUq5W5WaxzTLrYPtCiVIOVbVqIJJJ5nE="
    else if pkgs.go.GOARCH == "arm64" then
      "sha256-yXkgJW2SQcAFzjmBSAn2qo6O4m5AgMKwiT/LR+dqmzA="
    else
      builtins.throw "Unsupported arch ${pkgs.go.GOARCH}.";
};
```
