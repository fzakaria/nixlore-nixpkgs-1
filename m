From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama: not detecting GPU libraries
Date: Sat, 08 Feb 2025 19:29:42 +0000
Message-ID: <291217.c2645913056@nixpkgs.nixlore.dev>
In-Reply-To: <291217@nixpkgs.nixlore.dev>
References: <291217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291217#issuecomment-2645913056
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> rocm would be enabled like this, and should work without any other configuration:
> 
> services.ollama.enable = true;
> services.ollama.acceleration = "rocm";

And CUDA likewise?

```
services.ollama = {
  enable = true;
  acceleration = "cuda";
};
```

`nvidia-smi` still says `No running processes found` despite my active `ollama run llama3:8b`. But other stuff works with the gfx card:

```
+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI        PID   Type   Process name                              GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|    0   N/A  N/A     96603      C   ./testcu                                       48MiB |
+-----------------------------------------------------------------------------------------+
```
