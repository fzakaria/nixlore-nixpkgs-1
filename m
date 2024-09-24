From: "Sh0g0-1758" <Sh0g0-1758@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alive2: init at 0-unstable-2024-09-23
Date: Tue, 24 Sep 2024 06:30:55 +0000
Message-ID: <341643.rc1772709246@nixpkgs.nixlore.dev>
In-Reply-To: <341643.rc1772486033@nixpkgs.nixlore.dev>
References: <341643@nixpkgs.nixlore.dev> <341643.rc1772486033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341643#discussion_r1772709246
X-GitHub-Login: Sh0g0-1758
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alive2/package.nix b/pkgs/by-name/al/alive2/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    llvm_18
> +    ninja
> +  ];
> +
> +  postPatch = ''
> +    sed -i 's/git describe --tags --dirty --always/echo "05a964284056b38a6dc1f807e7acad64a0308328"/' CMakeLists.txt
> +    sed -i '/git /d' CMakeLists.txt
> +    sed -i '/GIT_/d' CMakeLists.txt

This gives the following error : 

```
Running phase: patchPhase
/nix/store/4bc217znkyb4p049irzmniyb1qafzph3-stdenv-linux/setup: eval: line 117: unexpected EOF while looking for matching `''
error: builder for '/nix/store/wl6qdy81rjksg0cyg7khdq7mffyyfkh0-alive2-unstable-2024-09-23.drv' failed with exit code 2;
       last 5 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/6bbziskqgxh7nr1a7aj5al7mldjzp3yi-source
       > source root is source
       > Running phase: patchPhase
       > /nix/store/4bc217znkyb4p049irzmniyb1qafzph3-stdenv-linux/setup: eval: line 117: unexpected EOF while looking for matching `''
       For full logs, run 'nix-store -l /nix/store/wl6qdy81rjksg0cyg7khdq7mffyyfkh0-alive2-unstable-2024-09-23.drv'.
```
