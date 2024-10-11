From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/pam:_Re=E2=80=90format_according_to_RFC_1?= =?utf-8?q?66?=
Date: Fri, 11 Oct 2024 15:30:18 +0000
Message-ID: <347937.c2407655591@nixpkgs.nixlore.dev>
In-Reply-To: <347937@nixpkgs.nixlore.dev>
References: <347937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347937#issuecomment-2407655591
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I succesfully ran all NixOS PAM tests except for `pam-file-contents`, which fails because it expects relative paths for some modules:

```
expected_lines = {
    "account required pam_unix.so",
    "account sufficient @@pam_krb5@@/lib/security/pam_krb5.so",
    "auth [default=die success=done] @@pam_ccreds@@/lib/security/pam_ccreds.so action=validate use_first_pass",
    "auth [default=ignore success=1 service_err=reset] @@pam_krb5@@/lib/security/pam_krb5.so use_first_pass",
    "auth required pam_deny.so",
    "auth sufficient @@pam_ccreds@@/lib/security/pam_ccreds.so action=store use_first_pass",
    "auth sufficient pam_rootok.so",
    "auth sufficient pam_unix.so likeauth try_first_pass",
    "password sufficient @@pam_krb5@@/lib/security/pam_krb5.so use_first_pass",
    "password sufficient pam_unix.so nullok yescrypt",
    "session optional @@pam_krb5@@/lib/security/pam_krb5.so",
    "session required pam_env.so conffile=/etc/pam/environment readenv=0",
    "session required pam_unix.so",
}
```

The module however generates absolute paths:

![Contents of /etc/pam.d/chfn on test machine](https://github.com/user-attachments/assets/87c2f5a4-47db-4c8f-9ca6-acf0d437976b)

Despite this deviation all required modules are listed in the file.
