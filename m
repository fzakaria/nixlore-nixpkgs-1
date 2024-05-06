From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama 0.1.31 -> 0.1.33
Date: Mon, 06 May 2024 00:04:00 +0000
Message-ID: <309330.r2039843214@nixpkgs.nixlore.dev>
In-Reply-To: <309330@nixpkgs.nixlore.dev>
References: <309330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309330#pullrequestreview-2039843214
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Also, since it's known that rocm is broken, `meta.broken` should be updated accordingly, unless/until the rocm build can be fixed.

``` diff
   meta = {
     description = "Get up and running with large language models locally";
     homepage = "https://github.com/ollama/ollama";
     changelog = "https://github.com/ollama/ollama/releases/tag/v${version}";
     license = licenses.mit;
     platforms = platforms.unix;
+    broken = enableRocm;
     mainProgram = "ollama";
     maintainers = with maintainers; [ abysssol dit7ya elohmeier ];
   };
```
