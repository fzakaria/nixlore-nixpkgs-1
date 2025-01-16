From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf: fix protoc used when cross-compiling
Date: Thu, 16 Jan 2025 15:48:01 +0000
Message-ID: <370155.c2596077690@nixpkgs.nixlore.dev>
In-Reply-To: <370155@nixpkgs.nixlore.dev>
References: <370155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370155#issuecomment-2596077690
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I thought about this again, and I think adding a setup-hook as below would be the better solution.
It has the benefit that the cross-compiled protobuf package can be used as dev package on the host, which would otherwise not be possible.
(Actually I am not sure that makes much sense with the way `buildPlatform` etc. work at the moment.)

```sh
ProtobufCMakeFlags() {
  cmakeFlagsArray+=(
    -DPROTOC_EXE="@build_protobuf@/bin/protoc"
  )
}

preConfigureHooks+=(ProtobufCMakeFlags)
```
^ has essentially the same effect as the previous patch to the CMake files, overriding the path to protoc.
