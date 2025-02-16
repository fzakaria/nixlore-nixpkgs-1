From: "jim3692" <jim3692@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Sun, 16 Feb 2025 15:07:55 +0000
Message-ID: <373790.c2661473392@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#issuecomment-2661473392
X-GitHub-Login: jim3692
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to solve the import issue with this hack. Bubblejail seems to work, running ex. `nix run .#bubblejail -- list`
```
  postInstall = ''
    mv $out/bin/bubblejail $out/bin/bubblejail.unwrapped
    touch $out/bin/bubblejail
    chmod +x $out/bin/bubblejail

    cat <<EOF >>$out/bin/bubblejail
    #!/usr/bin/env bash
    export PYTHONPATH="$PYTHONPATH:$out/lib/python3.12/site-packages"
    exec $out/bin/bubblejail.unwrapped "\''${@}"
    EOF
  '';
```
Sorry, but I am not very familiar with Nix's build systems, so it was the only thing I could come up with.
