From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Sun, 10 Nov 2024 18:40:31 +0000
Message-ID: <354969.c2466841169@nixpkgs.nixlore.dev>
In-Reply-To: <354969@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#issuecomment-2466841169
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With Ollama 0.3.12, the following command

```sh
ollama run llama3.2-vision
```

produced

```txt
pulling manifest
Error: pull model manifest: 412:

The model you are attempting to pull requires a newer version of Ollama.

Please download the latest version at:

https://ollama.com/download
```

With this PR, it just works ! =)

---

~~The AMD GPU seems to have low usage when generating stuff, i suspect it is not used and only CPU is used~~

Even when i rollback, i have the same behavior, i suspect that my GPU is not used also with previous version

---

I tried by setting `services.ollama.package`

https://gitlab.com/pinage404/dotfiles/-/commit/7b8160bf9a136766dd5727ec164c978fa50b5cec

And by using an overlay to replace `ollama` and `ollama-rocm` packages

https://gitlab.com/pinage404/dotfiles/-/commit/01ed3c22649530e2a8db46053cb9747781eb485a
