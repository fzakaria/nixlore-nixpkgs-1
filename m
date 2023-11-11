From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlint: 0.2.1 -> 0.3.0
Date: Sat, 11 Nov 2023 11:15:05 +0000
Message-ID: <266835.c1806787508@nixpkgs.nixlore.dev>
In-Reply-To: <266835@nixpkgs.nixlore.dev>
References: <266835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266835#issuecomment-1806787508
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> same error on x64 linux. however, if i use the previous protobuf release, 3.24.4, the build is fine.

disabling the warning as error in the compiler would work too but not sure how to pass compile flags into the gem stuff. what the compiler wants is.
```
rb_raise(rb_eRuntimeError, "%s", upb_Status_ErrorMessage(&status));
```
rather than
```
rb_raise(rb_eRuntimeError, upb_Status_ErrorMessage(&status));
```
so if there are format strings in the string returned by upb_Status_ErrorMessage it will not cause problems.
