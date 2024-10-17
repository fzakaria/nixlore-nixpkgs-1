From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotenberg fails because LibreOffice tries to write temp file to /
Date: Thu, 17 Oct 2024 02:10:52 +0000
Message-ID: <349123.c2418345824@nixpkgs.nixlore.dev>
In-Reply-To: <349123@nixpkgs.nixlore.dev>
References: <349123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349123#issuecomment-2418345824
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That code seems to eventually check the `HOME` env var here:
>
> [LibreOffice/core@`5cf912b`/sal/osl/unx/security.cxx#L354](https://github.com/LibreOffice/core/blob/5cf912b08e4a22f66ab1ec5fa601ba3e50e3c4cc/sal/osl/unx/security.cxx#L354)
>
> Adding it with
>
> ```
>   systemd.services.gotenberg.environment = {
>     HOME = "/run/gotenberg";
>   };
> ```
>
> Next failure:
>
> ```
> audit: type=1326 audit(1729129059.227:5): auid=4294967295 uid=61254 gid=61254 ses=4294967295 subj=kernel pid=3528423 comm="configmgrWriter" exe="/nix/store/a4yq73486ijfh4k1ci2bfds5rp4h7hkz-libreoffice-7.6.7.2/lib/libreoffice/program/soffice.bin" sig=31 arch=c000003e syscall=92 compat=0 ip=0x7fb66720c15b code=0x80000000
> ```
>
> Syscall 92 is `chown`.
>
> Interestingly, in strace it shows it as
>
> ```
> <... chown resumed>)            = 92
> +++ killed by SIGSYS (core dumped) +++
> ```
>
> where the return value is the system call number `92`; so this way one can find such cases a bit faster (search for `SIGSYS`, check if just above for the same thread, a syscall returned its syscall number).
>
> Adding
>
> ```nix
> systemd.services.gotenberg.serviceConfig.SystemCallFilter = lib.mkAfter ["@chown"]; 
> ```
>
> seems to fix that.
>
> But we continue with more errors -- see follow-up post.
> ## Not sure `SystemCallFilter` is good
>
> I'm not convinced the whole systemd [`SystemCallFilter`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#SystemCallFilter=) is a good idea.
>
> We're just guessing around which system calls the program might make.
>
> But we don't know that; we're not the authors of the program, and even those can't say for sure given libraries below it, such as libc, and whatever plugins `gotenberg` can use, may change over time.
>
> Then further, `@system-service` is documented as
>
> > A reasonable set of system calls
>
> That's vague, and there isn't even a link to what calls are included in that today. Who knows if `chown` is in or not?
>
> It feels like this will inevitably break, even if we get it to work for my Excel file today.

Does removing `SystemCallFilter` from the service fix(or introduce) any errors?
