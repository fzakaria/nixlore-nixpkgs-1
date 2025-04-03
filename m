From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: procmail
Date: Thu, 03 Apr 2025 15:03:29 +0000
Message-ID: <384714.c2776093754@nixpkgs.nixlore.dev>
In-Reply-To: <384714@nixpkgs.nixlore.dev>
References: <384714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384714#issuecomment-2776093754
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `nix-build --check --keep-failed` doesn't produce a `.check`, that indeed means the nondeterminism didn't trigger in your case.

Just to be sure it might be good to share the nixpkgs hash you're on. I'm on 2c8d3f48d33929642c1c12cd243df4cc7d2ce434 and I'm still seeing the nondeterminism.

https://build.opensuse.org/package/show/server:mail/procmail has two patches for reproducibility, but those don't really seem relevant to the diffoscope.

The most notable difference in the diffoscope log seems to be:
```
│ │ │ + mov    0x8(%rbp),%rax
│ │ │ + mov    %rax,0x20(%rsp)
│ │ │ + mov    0x1c(%rsp),%edx
│ │ │ + test   %edx,%edx
│ │ │ + je     40e67f <strstr@plt+0xc0ef>
│ │ │ + mov    %ebx,%eax
│ │ │ + mov    %edx,%ecx
│ │ │ + shl    %cl,%eax
│ │ │ + cmp    %eax,%ebx
│ │ │ + cmovl  %eax,%ebx
│ │ │ + lea    -0x1(%rdx),%eax
│ │ │ + mov    %eax,0x1c(%rsp)
│ │ │ + mov    0x20(%rsp),%rdi
│ │ │ + movslq %ebx,%rax
│ │ │ + add    %rdi,%rax
│ │ │ + cmp    %rax,%rdi
│ │ │ + jae    40e59c <strstr@plt+0xc00c>
│ │ │ + cmp    $0x4000,%ebx
│ │ │ + jle    40e6c2 <strstr@plt+0xc132>
│ │ │ + movslq %ebx,%rsi
│ │ │ + add    0x20(%rsp),%rsi
│ │ │ + mov    $0x1,%edx
│ │ │ + mov    %rbp,%rdi
│ │ │ + call   40e488 <strstr@plt+0xbef8>
│ │ │ + test   %eax,%eax
│ │ │ + jne    40e5af <strstr@plt+0xc01f>
│ │ │ + sar    $1,%ebx
│ │ │ + cmp    $0x4000,%ebx
│ │ │ + jg     40e69b <strstr@plt+0xc10b>
│ │ │ + movslq %ebx,%rsi
│ │ │ + add    0x20(%rsp),%rsi
│ │ │ + mov    $0x0,%edx
│ │ │ + mov    %rbp,%rdi
│ │ │ + call   40e488 <strstr@plt+0xbef8>
│ │ │ + jmp    40e5c3 <strstr@plt+0xc033>
│ │ │ + movl   $0x4,0x1c(%rsp)
│ │ │ + mov    $0x4000,%ebx
│ │ │ + jmp    40e6c2 <strstr@plt+0xc132>
│ │ │ - mov    $0x417214,%rdx
│ │ │ - mov    (%rdx),%eax
│ │ │ - or     $0x4,%eax
│ │ │ - mov    %eax,(%rdx)
│ │ │ - call   40d7f3 <strstr@plt+0xb263>
│ │ │ - mov    0x8(%rbx),%rax
│ │ │ - mov    %rax,0x10(%rsp)
│ │ │ - jmp    40e587 <strstr@plt+0xbff7>
│ │ │   call   402190 <__stack_chk_fail@plt>
│ │ │ - nopw   0x0(%rax,%rax,1)
```
This does relate to `strstr` so I suppose we could try applying the `reproducible.patch` from openSUSE.

Could you try building https://github.com/raboof/nixpkgs/tree/test-procmail-rb and sharing the result of `nix-hash /nix/store/v3w114hb0q5k7hkizd9whkhayhcn0qcz-procmail-3.24`? For me that results in b1fff516799b00156114711e32a4e444
