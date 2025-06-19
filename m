From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtee: init at 1.1.3
Date: Thu, 19 Jun 2025 11:07:54 +0000
Message-ID: <417973.rc2156740827@nixpkgs.nixlore.dev>
In-Reply-To: <417973.patch.ca596975ab05@nixpkgs.nixlore.dev>
References: <417973@nixpkgs.nixlore.dev> <417973.patch.ca596975ab05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417973#discussion_r2156740827
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtee/package.nix b/pkgs/by-name/dt/dtee/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    sourceProvenance = [ sourceTypes.fromSource ];
> +    maintainers = with maintainers; [ nomis ];
> +
> +    mainProgram = "dtee";
> +
> +    # Only Linux has reliable local datagram sockets
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "Run a program with standard output and standard error copied to files";
    longDescription = ''
      Run a program with standard output and standard error copied to files
      while maintaining the original standard output and standard error in
      the original order. When invoked as "cronty", allows programs to be run
      from cron, suppressing all output unless the process outputs an error
      message or has a non-zero exit status whereupon the original output
      will be written as normal and the exit code will be appended to standard
      error.
    '';

    homepage = "https://dtee.readthedocs.io/";
    downloadPage = "https://github.com/nomis/dtee/releases/tag/${finalAttrs.version}";
    changelog = "https://dtee.readthedocs.io/en/${finalAttrs.version}/changelog.html";

    license = lib.licenses.gpl3Plus;
    sourceProvenance = [ lib.sourceTypes.fromSource ];
    maintainers = with lib.maintainers; [ nomis ];
    mainProgram = "dtee";
    # Only Linux has reliable local datagram sockets
    platforms = lib.platforms.linux;
  };
```
