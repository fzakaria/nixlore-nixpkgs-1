From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] visual-hexdiff: init at 0.0.53
Date: Wed, 20 Nov 2024 08:09:04 +0000
Message-ID: <327172.rc1849806715@nixpkgs.nixlore.dev>
In-Reply-To: <327172.patch.aef0614650a9@nixpkgs.nixlore.dev>
References: <327172@nixpkgs.nixlore.dev> <327172.patch.aef0614650a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327172#discussion_r1849806715
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/visual-hexdiff/package.nix b/pkgs/by-name/vi/visual-hexdiff/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Visual hexadecimal difference editor";
> +    homepage = "http://tboudet.free.fr/hexdiff/";
> +    license = licenses.wtfpl;
> +    maintainers = with maintainers; [ erictapen ];
> +    mainProgram = "hexdiff";
> +    platforms = platforms.all;

Please fix or mark as broken for darwin
```
clang -o sel_file.o -c sel_file.c -g -DVERSION=\"0.0.53\" -DTRACE=0  -ansi
sel_file.c:22:7: error: conflicting types for 'strdup'
char *strdup(char *);
      ^
/nix/store/9l0nxr441n8qr0dk5n48m38dz4dswmg5-apple-sdk-10.12.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/string.h:117:7: note: previous declaration is here
char    *strdup(const char *__s1);
         ^
1 error generated.
```
