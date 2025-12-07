From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Sun, 07 Dec 2025 14:21:14 +0000
Message-ID: <348202.rc2596343000@nixpkgs.nixlore.dev>
In-Reply-To: <348202.rc2596308589@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.rc2596308589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r2596343000
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix
> @@ -0,0 +1,78 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    core
> +    c-shared-utility
> +    macro-utils-c
> +    umock-c
> +  ];

> Is that the reason why you are using it?

Precisely. For example `messaging-eventhubs` doesn't list any of those as direct dependencies, but fails to configure if they are not present transitively.
