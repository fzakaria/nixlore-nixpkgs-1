From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vllm
Date: Thu, 05 Jun 2025 20:55:46 +0000
Message-ID: <413831.c2946209852@nixpkgs.nixlore.dev>
In-Reply-To: <413831@nixpkgs.nixlore.dev>
References: <413831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413831#issuecomment-2946209852
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
    (pkgs.vllm.override { 
        cudaSupport = true;
    })
```

You can't just enable cudaSupport for one package, every dependency (at least torch in this case) should have cuda support enabled. For simplicity, it can be enabled globally:

```nix
nixpkgs.config.cudaSupport = true;
```
