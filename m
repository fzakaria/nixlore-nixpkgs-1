From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] swift: fix build with the new SDK pattern
Date: Thu, 10 Oct 2024 17:20:40 +0000
Message-ID: <346947.rc1795833396@nixpkgs.nixlore.dev>
In-Reply-To: <346947.rc1795804047@nixpkgs.nixlore.dev>
References: <346947@nixpkgs.nixlore.dev> <346947.rc1795804047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346947#discussion_r1795833396
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -179,11 +172,20 @@ let
> [...]
> +        "$SDKROOT/usr/lib/swift/ObjectiveC.swiftmodule" \
> +        "$SDKROOT/usr/lib/swift/libswiftCore.tbd" \
> +        "$SDKROOT/usr/lib/swift/libswiftCoreFoundation.tbd" \
> +        "$SDKROOT/usr/lib/swift/libswiftDispatch.tbd" \
> +        "$SDKROOT/usr/lib/swift/libswiftFoundation.tbd" \
> +        "$SDKROOT/usr/lib/swift/libswiftObjectiveC.tbd" \
>          $out/lib/swift/
>      '';

The Swift bootstrap seems to be sensitive about whether it gets its own files or those from the SDK. Having duplicates causes problems.
