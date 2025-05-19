From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mold 2.39 segfault on darwin
Date: Mon, 19 May 2025 08:23:32 +0000
Message-ID: <407674.c2890091910@nixpkgs.nixlore.dev>
In-Reply-To: <407674@nixpkgs.nixlore.dev>
References: <407674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407674#issuecomment-2890091910
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had some more time to look into this during the weekend:

- Using the bundled `tbb` with `-DMOLD_USE_SYSTEM_TBB:BOOL=OFF` (2022.0) also works fine. So to me it seems like it's only an issue with dynamic linking
- Placed a debugger on `global_control_release` and it only gets called once, so I don't think we're double freeing or anything like that. However the segfault does happen when freeing memory.
- Checked that `global_control_acquire` gets called so memory is initialised in the first place. It is.
