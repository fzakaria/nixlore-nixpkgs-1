From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Wed, 13 Dec 2023 20:41:23 +0000
Message-ID: <262152.rc1425862921@nixpkgs.nixlore.dev>
In-Reply-To: <262152.rc1378330740@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev> <262152.rc1378330740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#discussion_r1425862921
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -0,0 +1,603 @@
> [...]
> +    # IORegisterForSystemPower can be allowed with
> +    #
> +    #     propagatedSandboxProfile = ''
> +    #       (allow iokit-open (iokit-user-client-class "RootDomainUserClient"))
> +    #     '';
> +    #
> +    # I do not know yet how to allow IOPMAssertion{CreateWithName,Release}
> +    ./darwin_sleep.patch

It would make it impossible to test bazel_7 _inside_ a nix derivation. (Or am I mixing things up ?)
