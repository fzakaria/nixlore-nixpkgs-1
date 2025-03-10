From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron-{bin,source,chromedriver}_35: init at 35.0.3
Date: Mon, 10 Mar 2025 21:48:19 +0000
Message-ID: <387294.c2711923910@nixpkgs.nixlore.dev>
In-Reply-To: <387294@nixpkgs.nixlore.dev>
References: <387294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387294#issuecomment-2711923910
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main suspect upon first glance is `out_dir`. I encountered it when I was looking at where else `ELECTRON_OUT_DIR` was used. I don't have time to track it down today.

It sucks a lot that this was so late in the build process.
Perhaps we can add an extra job (like the header job) to the build so that we don't have to build everything.

---
Edit: `--out-dir .` is being passed to the python script so I might be wrong.
