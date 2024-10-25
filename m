From: "j-a-m-l" <j-a-m-l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow setting `authUserPass.username` without the password (OpenVPN) or ask for both
Date: Fri, 25 Oct 2024 10:53:00 +0000
Message-ID: <351142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351142
X-GitHub-Login: j-a-m-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

```nix
  services.openvpn.servers = {
    myvpn = {
      config = "config myvpn.opvn";

      # This fails because the password is not included
      authUserPass = {
        username = "my-vpn-user";
      };
    };
  };
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure the VPN client to use password (`auth-user-pass`)
2. Set only the username
3. Start the service (`systemctl start openvpn-myvpn.service`)

### Expected behavior
It should ask for the password, but instead it fails with
```
error: The option `services.openvpn.servers.myvpn.authUserPass.password' is used but not defined.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351142
