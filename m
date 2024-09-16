From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/{assertions,warnings}: implement as tree-like attrs
Date: Mon, 16 Sep 2024 19:05:12 +0000
Message-ID: <342372.rc1761715692@nixpkgs.nixlore.dev>
In-Reply-To: <342372.patch.7e40b6fa0ba9@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev> <342372.patch.7e40b6fa0ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372#discussion_r1761715692
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -321,39 +321,39 @@ in
> [...]
> +    in {
> +      topologicallySorted = {
> +        assertion = ! (fileSystems' ? cycle);
> +        message = ''
> +          The ‘fileSystems’ option can't be topologically sorted:
> +          mountpoint dependency path ${ls " -> " fileSystems'.cycle or []} loops to ${ls ", " fileSystems'.loops or []}
> +        '';
> +      };

For anyone interested, this is an example of an assertion that earlier relied on its error condition. It was expecting both `fileSystems'.cycle` and `fileSystems'.loops` to exist, implied by `fileSystems' ? cycle`.
