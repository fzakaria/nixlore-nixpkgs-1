From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_spotube:_3.8.3_=E2=86=92_3.9.0_|_add_aarch64-li?= =?utf-8?q?nux_support.?=
Date: Mon, 30 Dec 2024 22:33:31 +0000
Message-ID: <368631.c2565974988@nixpkgs.nixlore.dev>
In-Reply-To: <368631@nixpkgs.nixlore.dev>
References: <368631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368631#issuecomment-2565974988
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When doing `git rebase -i HEAD~5` the last 5 commits will be edited. In this case you edited the last 5 commits, but you only needed to edit the last 2, so the 3 extra commits got "edited" as well (even if nothing changed). You can remove those 3 commits by doing `git rebase -i HEAD~5`
This will appear:
```
pick 7b04c187df57 sfeed: 2.0 -> 2.1
pick e0d47e630c1d sfeed: modernize
pick 24f0766aca08 distribution: 3.0.0-rc.1 -> 3.0.0-rc.2
pick 418aa56d8859 maintainers: add damidoug
pick 6384c3751edb spotube: 3.8.3 → 3.9.0 | add aarch64-linux support
```

You will need to drop the 3 unneeded commits.

you either have to remove the unneeded commits:
```
pick 418aa56d8859 maintainers: add damidoug
pick 6384c3751edb spotube: 3.8.3 → 3.9.0 | add aarch64-linux support
```
or you have to write `drop` instead of `pick`
```
drop 7b04c187df57 sfeed: 2.0 -> 2.1
drop e0d47e630c1d sfeed: modernize
drop 24f0766aca08 distribution: 3.0.0-rc.1 -> 3.0.0-rc.2
pick 418aa56d8859 maintainers: add damidoug
pick 6384c3751edb spotube: 3.8.3 → 3.9.0 | add aarch64-linux support
```


If you accidentally start rebasing more than what you need you can cancel the rebase by deleting all of the text.
