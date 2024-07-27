From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nixf-tidy.yml: init
Date: Sat, 27 Jul 2024 03:41:39 +0000
Message-ID: <330066.c2253733590@nixpkgs.nixlore.dev>
In-Reply-To: <330066@nixpkgs.nixlore.dev>
References: <330066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330066#issuecomment-2253733590
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still another problem, it looks like the old error message is not cleared when the new error message appears. If you change the title or the like, multiple error messages may be generated

This is getting more messy, but I believe you should be able to only conditionally output the errors using something like

```bash
if [[ "${{github.event_name}}" == 'edited' ]]; then
  echo "Edited the PR"
  if [[ -z "${{github.event.edited.changes.base}}" ]]; then
    echo "But didn't change the base branch, only the description/title"
    # Don't output errors
  else
    # Do output errors, rare case of changing the base branch, which might cause different errors. Can't void the old ones unfortunately though, but should happen rarely.
  fi
else
  # Do output errors
fi
```
