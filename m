From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ext3grep: init at 0.10.2
Date: Mon, 12 Feb 2024 21:01:55 +0000
Message-ID: <288134.rc1486768334@nixpkgs.nixlore.dev>
In-Reply-To: <288134.rc1485954956@nixpkgs.nixlore.dev>
References: <288134@nixpkgs.nixlore.dev> <288134.rc1485954956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288134#discussion_r1486768334
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/ext3grep/package.nix b/pkgs/by-name/ex/ext3grep/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tool to investigate an ext3 file system for deleted content and possibly recover it";
> +    mainProgram = "ext3grep";
> +    homepage = "https://code.google.com/archive/p/ext3grep/";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.unix;

ok -- it looks like the [failures](https://logs.ofborg.org/?key=nixos/nixpkgs.288134&attempt_id=e407ad98-9edc-40cb-8598-d9334114e489) on darwin

```console
In file included from custom.cc:28:
./ext3.h:107:40: error: use of undeclared identifier 'i_uid_low'; did you mean 'uid_low'?
    __u16 uid_low(void) const { return i_uid_low; }
                                       ^~~~~~~~~
                                       uid_low
./ext3.h:107:11: note: 'uid_low' declared here
    __u16 uid_low(void) const { return i_uid_low; }
          ^
./ext3.h:107:40: error: reference to non-static member function must be called; did you mean to call it with no arguments?
    __u16 uid_low(void) const { return i_uid_low; }
                                       ^~~~~~~~~
[...]
```

 are due to defines in `ext2_fs.h` in the `e2fsprogs` package and they are ifdef'd for linux or kernel only
```c
#if defined(__KERNEL__) || defined(__linux__)
#define i_reserved1     osd1.linux1.l_i_reserved1
#define i_frag          osd2.linux2.l_i_frag
#define i_fsize         osd2.linux2.l_i_fsize
#define i_uid_low       i_uid
#define i_gid_low       i_gid
#define i_uid_high      osd2.linux2.l_i_uid_high
#define i_gid_high      osd2.linux2.l_i_gid_high
```

so i think this should just be `platforms.linux`
