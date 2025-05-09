From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_curl-impersonate_0.8.0_=E2=86=92_0.8.2?=
Date: Fri, 09 May 2025 20:29:55 +0000
Message-ID: <369972.c2867810555@nixpkgs.nixlore.dev>
In-Reply-To: <369972@nixpkgs.nixlore.dev>
References: <369972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369972#issuecomment-2867810555
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good! Let me know which option you prefer, and feel free to make a draft pull request to update the package. If I can see where you are stuck, I can help.

Regarding the error: "checking whether the C compiler works... no", we can see which changes were made to `Makefile.in` and revert those changes to avoid the compilation error:

```
postPatch = ''
    substituteInPlace Makefile.in \
      --replace-fail "-pthread -lc++" ""
    substituteInPlace Makefile.in \
      --replace-fail "CXXFLAGS=\"-stdlib=libc++\" LDFLAGS=\"-lc++\"" ""
  '';
```

(But other error still remain, updating this package does not seem to be so easy.)
