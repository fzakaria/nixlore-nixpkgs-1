From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dyalog: isolates (parallel forEach and co) appear to be broken
Date: Sat, 01 Jun 2024 19:31:10 +0000
Message-ID: <316439.c2143559432@nixpkgs.nixlore.dev>
In-Reply-To: <316439@nixpkgs.nixlore.dev>
References: <316439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316439#issuecomment-2143559432
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Phew, finally found it! The issue was with the `APLProcess` class, which auto-crashed when created. I redirected its output to a file, and it turns out that because I didn't patch `dyalog.rt` to require `ncurses` it wasn't able to load it, thus erroring out.
