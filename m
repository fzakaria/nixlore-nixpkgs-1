From: "SamuelH98" <SamuelH98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The pkg whitesur-gtk-theme doesnt work with most apps
Date: Mon, 27 Jan 2025 17:07:39 +0000
Message-ID: <366254.c2616390859@nixpkgs.nixlore.dev>
In-Reply-To: <366254@nixpkgs.nixlore.dev>
References: <366254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366254#issuecomment-2616390859
X-GitHub-Login: SamuelH98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i present to you my my terrible workaround
```
systemd.user.services.installThemes = {
  Unit = {
    After = [ "local-fs.target" "network.target" ];
  };
  Service = {
    ExecStart = "${pkgs.writeShellScript "installThemes" ''
      # Create a temporary directory for the clone
      clone_dir="$HOME/WhiteSur-gtk-theme"
      
      # Clone the repository
      git clone https://github.com/sjhaleprogrammer/WhiteSur-gtk-theme-no-setterm "$clone_dir"
      
      # Change to the cloned directory
      cd "$clone_dir" || exit 1
      
      # Make all files executable recursively
      find . -type f -exec chmod +x {} \;
      
      if [ -f "./install.sh" ]; then
        echo "Attempting to install WhiteSur GTK Theme..."
        
        # Run the installation script from within its directory
        bash "./install.sh" -l

        bash "./tweaks.sh" -f darker 

        # Clean up after installation
        cd "$HOME"
        rm -rf "$clone_dir"
      else
        echo "Theme installation script not found"
        exit 1
      fi
    ''}";
    Environment = ''
      PATH=${pkgs.sassc}/bin:${pkgs.toybox}/bin:${pkgs.findutils}/bin:${pkgs.git}/bin:${pkgs.coreutils}/bin:${pkgs.bash}/bin:${pkgs.which}/bin:${pkgs.getent}/bin:${pkgs.util-linux}/bin:${pkgs.glib.dev}/bin:${pkgs.libxml2.bin}/bin:${pkgs.sudo}/bin:${pkgs.firefox}/bin:$PATH
      REPO_DIR=$HOME/WhiteSur-gtk-theme
      SYSTEMD_LOG_LEVEL=debug
    '';
    Type = "oneshot";
  };
  Install = {
    WantedBy = [ "default.target" ];
  };
}; 
```
