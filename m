From: "Rishabh5321" <Rishabh5321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] better-control: init at 6.11.6
Date: Mon, 19 May 2025 03:44:48 +0000
Message-ID: <408413.rc2094787268@nixpkgs.nixlore.dev>
In-Reply-To: <408413.rc2094553158@nixpkgs.nixlore.dev>
References: <408413@nixpkgs.nixlore.dev> <408413.rc2094553158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408413#discussion_r2094787268
X-GitHub-Login: Rishabh5321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  '';
> +
> +  # Project has no tests
> +  doCheck = false;
> +
> +  postFixup = ''
> +    wrapPythonProgramsIn "$out/share/better-control" "$out $pythonPath"
> +  '';

```
❯ ls -a ./result/bin                                                                                                                                                     ⏎
 better-control   control
```
Without it get the error for  `pygobject3`.
```
❯ ./result/bin/better-control
Traceback (most recent call last):
  File "/nix/store/1v99xivv91h2aqzdrgrpif5m2f8d7mwz-better-control-v6.11.6/share/better-control/better_control.py", line 6, in <module>
    import gi  # type: ignore
    ^^^^^^^^^
ModuleNotFoundError: No module named 'gi'
```
