From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-swift: init at 1.28.2
Date: Sun, 23 Jun 2024 17:57:26 +0000
Message-ID: <321607.rc1650154057@nixpkgs.nixlore.dev>
In-Reply-To: <321607.patch.8cd0099261fc@nixpkgs.nixlore.dev>
References: <321607@nixpkgs.nixlore.dev> <321607.patch.8cd0099261fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321607#discussion_r1650154057
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-swift/package.nix b/pkgs/by-name/pr/protoc-gen-swift/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  meta = {
> +    description = "Protobuf plugin for generating Swift code";
> +    homepage = "https://github.com/apple/swift-protobuf";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ matteopacini ];
> +    mainProgram = "protoc-gen-swift";
> +    platforms = swift.meta.platforms;
> +    badPlatforms = swift.meta.badPlatforms;

Out of curiosity: would this work and possibly be an improvement?
```suggestion
    inherit (swift.meta) platforms badPlatforms;
```
