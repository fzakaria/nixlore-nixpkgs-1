From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Tue, 06 Feb 2024 20:44:02 +0000
Message-ID: <286172.rc1480517127@nixpkgs.nixlore.dev>
In-Reply-To: <286172.rc1480392881@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev> <286172.rc1480392881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#discussion_r1480517127
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -1022,15 +1096,26 @@ in {
>            This is done by default unless you manually configure either of those settings.
>          '';
>        }
> -    ];
> +    ]
> +    ++ (map (listener: {
> +      assertion = listener.path == null || (listener.bind_addresses == null && listener.port == null && listener.tls == null);

I'm stuck at fixing the assertion. See the last fixup commit.

```
trace: null

[...]

       error:
       Failed assertions:
       - Listener configured with UNIX domain socket () ignores the following options:
         - bind_addresses=127.0.0.1 ::1
         - port=8448
         - tls=1
 ````

The `listener.path` traces as `null`, and the assertion checks for `listener.path != null`.
