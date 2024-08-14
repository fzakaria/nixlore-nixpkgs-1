From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-sign: Fix program name in help text
Date: Wed, 14 Aug 2024 17:53:07 +0000
Message-ID: <334657.r2238851027@nixpkgs.nixlore.dev>
In-Reply-To: <334657@nixpkgs.nixlore.dev>
References: <334657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334657#pullrequestreview-2238851027
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for creating this PR, I didn't catch that the help menu was wrong.

Your solution uses `sed`, however I think that using `substituteInPlace` with `--replace-fail` is a bit better, since it will fail if there's nothing to substitute.

```
substituteInPlace $exe \
  --replace-fail "ArgumentParser(" "ArgumentParser(prog='$exe',"
```

something like this should work.

---

Another solution would be to keep the unwrapped scripts in a different directory, so that they can have the same name, thus not messing up the displayed name.

---

Also, please add a comment into the script saying why we're doing this replacement.
