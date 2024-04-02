From: "Vilsol" <Vilsol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui_beta: 8.10.28-11 -> 8.10.28-21 + refactor
Date: Tue, 02 Apr 2024 22:19:54 +0000
Message-ID: <295926.c2033198434@nixpkgs.nixlore.dev>
In-Reply-To: <295926@nixpkgs.nixlore.dev>
References: <295926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295926#issuecomment-2033198434
X-GitHub-Login: Vilsol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@savannidgerinel I have a suspicion that the keyring helper still is used somewhere, as I am failing to build this beta release:~~
```
error: builder for '/nix/store/lbjn1mf9b2zav6299bd7swlvfw1cwzjw-ensure-all-wrappers-paths-exist.drv' failed with exit code 1;
       last 4 log lines:
       > Checking that Nix store paths of all wrapped programs exist... FAIL
       > The path /nix/store/wmdwmcqs9hszjhaqkx5y5m9aapdkavsa-1password-8.10.28-21.BETA/share/1password/1Password-KeyringHelper does not exist!
       > Please, check the value of `security.wrappers."1Password-KeyringHelper".source`.
```

My mistake. I am using programs from stable and the package from unstable. How can I solve this?

```nix
programs._1password-gui = {
  enable = true;
  package = unstable._1password-gui-beta.override {polkitPolicyOwners = ["vilsol"];};
  polkitPolicyOwners = ["vilsol"];
};
```
