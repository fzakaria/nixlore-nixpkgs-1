From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 17.2.0 -> 17.7.0
Date: Mon, 28 Oct 2024 13:46:28 +0000
Message-ID: <349268.c2441637381@nixpkgs.nixlore.dev>
In-Reply-To: <349268@nixpkgs.nixlore.dev>
References: <349268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349268#issuecomment-2441637381
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, huh.

```
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -175,5 +175,5 @@
                                   OSType: (string) (len=5) "linux",
                                -  Architecture: (string) (len=6) "x86_64",
                                +  Architecture: (string) (len=5) "arm64",
                                   Name: (string) (len=65) "registry.gitlab.com/gitlab-org/gitlab-runner/gitlab-runner-helper",
                                -  Tag: (string) (len=14) "x86_64-v17.4.1",
                                +  Tag: (string) (len=13) "arm64-v17.4.1",
                                   IsSupportingLocalImport: (bool) true,
                Test:           TestPrepare/autoset_helper_arch_and_os_on_non_windows_does_not_need_windows_kernel_version
```

This looks like an obvious oversight and we should disable that test on aarch64. I don't use or maintain this package, so I'll leave that up to the maintainers who should be subscribed here already.

If they don't want to support aarch64, I think it'd be fine to break support as it's a lower support tier platform but that's not my decision to make I think.
