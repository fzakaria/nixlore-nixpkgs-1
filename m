From: "Rishabh5321" <Rishabh5321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] better-control: init at 6.11.6
Date: Thu, 03 Apr 2025 06:34:30 +0000
Message-ID: <395656.c2774630939@nixpkgs.nixlore.dev>
In-Reply-To: <395656@nixpkgs.nixlore.dev>
References: <395656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395656#issuecomment-2774630939
X-GitHub-Login: Rishabh5321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please use buildPythonApplication

`buildPythonApplication` requires `setup.py` which is not present in the repository

I have used AUR pkg as a reference for this pkg build here is the reference 

````
package() {
    set -e  # Exit on error if any command fails
    cd "$srcdir/better-control"

    # Create installation directories
    install -dm755 "$pkgdir/usr/share/better-control"
    install -dm755 "$pkgdir/usr/bin"
    install -dm755 "$pkgdir/usr/share/applications"

    # Install all source files
    cp -r src/* "$pkgdir/usr/share/better-control/"

    # Install main Python script (correct filename)
    install -Dm755 src/better_control.py "$pkgdir/usr/share/better-control/better_control.py"

    # Create the executable script
    echo '#!/bin/bash' > "$pkgdir/usr/bin/better-control"
    echo 'python3 /usr/share/better-control/better_control.py "$@"' >> "$pkgdir/usr/bin/better-control"
    chmod 755 "$pkgdir/usr/bin/better-control"

    # Create control symlink
    ln -sf better-control "$pkgdir/usr/bin/control"

    # Install desktop file
    sed 's|Exec=/usr/bin/control|Exec=/usr/bin/better-control|' \
        src/control.desktop > "$pkgdir/usr/share/applications/better-control.desktop"
}
````
