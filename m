From: "jjttjj" <jjttjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jextract breaks with anonamous structs when using latest clang
Date: Mon, 05 Aug 2024 21:33:38 +0000
Message-ID: <332575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332575
X-GitHub-Login: jjttjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

It is mentioned in the [jextract](https://github.com/openjdk/jextract/tree/master?tab=readme-ov-file#building) readme that 13.0.0 is the "recommended" version of the C libclang API.

The particular problem I hit was attempting to use jextract on  C header file that used an anonymous struct. 

I'm not sure if that's just one of a small number of issues with using the latest libclang, but this seems like a fairly common thing people would run into. 

I have verified that using libclang version 13 fixes this issue.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use an anonymous struct in C code
2. Call jextract on that header file

Non valid java code will be in the generated java files.


The issue is reported upstream and [described in detail here](https://bugs.openjdk.org/browse/CODETOOLS-7903480?focusedId=14654144&page=com.atlassian.jira.plugin.system.issuetabpanels%3Acomment-tabpanel):
> ```
> typedef struct {
>     struct {
>         struct {
>             char y;
>         } Flags;
>     };
> } P;
>``` 
>
> This uses the weird name for the anonymous struct as a Java class name:
> 
>     public static class struct (unnamed at nestedInsideAnon.h:3:9) {
> 
> Which fails to compile (obviously). 
> 


### Expected behavior
I would expect jextract to be able to handle anonamous structs in c headers.
At a higher level I would expect the nix pkg to use the recommended version of clang.

### Notify maintainers

@jlesquembre 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, NixOS, 24.11 (Vicuna), 24.11.20240709.feb2849`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/xr9wjzx0cdnwkmhzz74h8lphgn5jmyv3-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332575
