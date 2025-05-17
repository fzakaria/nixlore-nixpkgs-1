From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Google Authenticator 2FA support over XRDP
Date: Sat, 17 May 2025 18:26:32 +0000
Message-ID: <407736.c2888526877@nixpkgs.nixlore.dev>
In-Reply-To: <407736@nixpkgs.nixlore.dev>
References: <407736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407736#issuecomment-2888526877
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Majiir yes, it seems legit... According to Xrdp docs, PAM needs `use_first_pass`. What if I will implement it as an option like:
```nix
          allowNullOTP = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = ''
              Whether to allow login for accounts that have no OTP set
              (i.e., accounts with no OTP configured or no existing
              {file}`~/.google_authenticator`).
            '';
          };
          forwardPass = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = ''
              The authentication provides a single field requiring
              the user's password followed by the one-time password (OTP).
            '';
          };
```
inside `googleAuthenticator`, and then:
```nix
{
  name = "google_authenticator";
  enable = cfg.googleAuthenticator.enable;
  control = "required";
  modulePath = "${pkgs.google-authenticator}/lib/security/pam_google_authenticator.so";
  settings = {
    no_increment_hotp = true;
    forward_pass = cfg.googleAuthenticator.forwardPass;
    nullok = cfg.googleAuthenticator.allowNullOTP;
  };
}
```
