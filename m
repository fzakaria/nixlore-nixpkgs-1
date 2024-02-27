From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: init at 2.10.1
Date: Tue, 27 Feb 2024 22:45:00 +0000
Message-ID: <291647.c1967811590@nixpkgs.nixlore.dev>
In-Reply-To: <291647@nixpkgs.nixlore.dev>
References: <291647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291647#issuecomment-1967811590
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm, i might not really get the RFC yet:

```
$ nix-build -A localai --with-tts
error: unexpected argument '--with-tts'
$ nix run nixpkgs#nixpkgs-review -- pr 291647 --with-tts
usage: /nix/store/i47y1c2dcsr877irqrc81qgrlcmhzgip-nixpkgs-review-2.10.3/bin/nixpkgs-review
$ nix run nixpkgs#nixpkgs-review -- pr 291647 --extra-nixpkgs-config '{ with_tts = true; }'
1 package built:
local-ai
$ ./results/local-ai/bin/.local-ai-wrapped
http://localhost:8080
$ curl http://localhost:8080/tts -H "Content-Type: application/json" -d '{
  "input": "Hello world",
  "model": "tts"
}'
{"error":{"code":500,"message":"grpc process not found: /tmp/localai/backend_data/backend-assets/grpc/piper. some backends(stablediffusion, tts) require LocalAI compiled with GO_TAGS","type":""}}
```

moreover tho, would it be possible to get `BUILD_TYPE=clblas` supported here as well by say a `with_clblas` maybe?
