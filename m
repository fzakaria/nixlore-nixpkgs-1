From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: make patches unconditional
Date: Mon, 21 Oct 2024 19:59:48 +0000
Message-ID: <350297.c2427603927@nixpkgs.nixlore.dev>
In-Reply-To: <350297@nixpkgs.nixlore.dev>
References: <350297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350297#issuecomment-2427603927
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`avr-size.patch` adds an additional option that's not standard behaviour. I'm split on whether I would do this conditionally, so I leave it up to your judgement.
```diff
-  -A|-B|-G  --format={sysv|berkeley|gnu}  Select output style (default is %s)\n\
+  -A|-B|-G|-C  --format={sysv|berkeley|gnu|avr}  Select output style (default is %s)\n\
+            --mcu=<avrmcu>            MCU name for AVR format only\n\
```
