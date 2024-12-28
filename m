From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `clang -nostdinc` generates spurious unuused command line argument warnings
Date: Sat, 28 Dec 2024 16:04:26 +0000
Message-ID: <368850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368850
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit 7047ba9ccbdf730d726c44de5e9182b4689b3f32 removed a clang patch and uses the `-nostdlibinc` command line flag instead. this is mostly fine, and unnoticeable from the user's perspective. 

except when the user passes `-nostdinc` also. without this change, `clang` won't complain; but now `clang` prints:

```
clang: warning: argument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument]
```

this breaks packages that are built with `-Werror`, such as the linux kernel.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368850
