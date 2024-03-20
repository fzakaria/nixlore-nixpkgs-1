From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: Add needed rocm libraries to rocmPath
Date: Wed, 20 Mar 2024 23:05:04 +0000
Message-ID: <297447.c2010859081@nixpkgs.nixlore.dev>
In-Reply-To: <297447@nixpkgs.nixlore.dev>
References: <297447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297447#issuecomment-2010859081
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ulrikstrid Thank you for this. It seems strange that ollama lost the ability to detect libraries exposed through `buildInputs`, but I'm glad it's this simple to get ollama to build again.

Unfortunately, this isn't a complete fix. While ollama seems to build correctly now, it doesn't detect the rocm libraries at runtime. So, it still can't use the gpu, and falls back to cpu mode. I did try adding all the rocm libs to the wrapper script, but that didn't do anything.

This is good progress, and I'm happy to see it. It looks ready to merge to me.
