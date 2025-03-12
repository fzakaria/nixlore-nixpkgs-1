From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zitadel: 2.58.3 -> 2.71.1
Date: Wed, 12 Mar 2025 18:37:26 +0000
Message-ID: <388353.c2718778027@nixpkgs.nixlore.dev>
In-Reply-To: <388353@nixpkgs.nixlore.dev>
References: <388353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388353#issuecomment-2718778027
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just built a pristine live iso from the merged commit and ran these:
```bash
nom build --no-link --print-build-logs --print-out-paths -v -f . yarn nodejs grpc-gateway protoc-gen-grpc-web protoc-gen-js buf cacert protoc-gen-go protoc-gen-go-grpc protoc-gen-validate sass statik zitadel.src stdenv bashNonInteractive bashInteractive nodejs-slim_22 go nix-prefetch-git
nom build --no-link --print-build-logs --print-out-paths -v -f . zitadel --offline
```
Which indeed threw that error.
I fixed the hash, ran the GC, and repeated the above commands.
It built properly.

ffs why does protobuf need network connectivity
