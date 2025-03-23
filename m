From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nabi: 1.0.0 -> 1.0.1
Date: Sun, 23 Mar 2025 13:59:09 +0000
Message-ID: <392355.c2746232272@nixpkgs.nixlore.dev>
In-Reply-To: <392355@nixpkgs.nixlore.dev>
References: <392355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392355#issuecomment-2746232272
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While refactoring the file, also update the `meta.homepage` to reflect the new repo.

Also, you can push down the lib to improve the performance:
```diff
---  meta = with lib; {
+++  meta = {
    description = "Easy Hangul XIM";
    mainProgram = "nabi";
    homepage = "https://github.com/choehwanjin/nabi";
    changelog = "https://github.com/libhangul/nabi/blob/nabi-${version}/NEWS";
---    license = licenses.gpl2Plus;
+++    license = lib.licenses.gpl2Plus;
---    maintainers = [ maintainers.ianwookim ];
+++    maintainers = with lib.maintainers; [ ianwookim ];
---    platforms = platforms.linux;
+++    platforms = lib.platforms.linux;
  };
```
