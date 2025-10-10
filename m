From: "cgahr" <cgahr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tide configure not present in $PATH
Date: Fri, 10 Oct 2025 19:09:12 +0000
Message-ID: <284624.c3391925548@nixpkgs.nixlore.dev>
In-Reply-To: <284624@nixpkgs.nixlore.dev>
References: <284624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284624#issuecomment-3391925548
X-GitHub-Login: cgahr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the solution, we were using 'fishPlugins.tide' incorrectly. It should be 
```nix
  programs.fish = {
    enable = true;
    plugins = [
      { name = "tide"; src = pkgs.fishPlugins.tide.src; }
      # alternatively:
      { name = "tide"; inherit (pkgs.fishPlugin.tide) src; }
    ];
  };
```
Note the `.src`! With this change, `tide` is working correctly for me.

For the configuration, you might need something like
```nix
  home.activation.tide-configure = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    :tide configure --auto --style=Lean --prompt_colors='True color' --show_time='24-hour format' --lean_prompt_height='Two lines' --prompt_connection=Disconnected --prompt_spacing=Sparse --icons='Few icons' --transient=Yes:
  '';
```
to configure it declaratively.
