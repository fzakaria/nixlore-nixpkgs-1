From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: testers.runNixOSTest: empty test errors on cleanup
Date: Fri, 20 Sep 2024 15:18:11 +0000
Message-ID: <343287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343287
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Empty NixOS test errors on cleanup.

### Steps To Reproduce
1. Run empty NixOS test:
  ```
  { testers, ... }:
  testers.runNixOSTest {
    name = "nixos-empty-test";
    nodes.machine1 = { config, pkgs, ... }: {
        # Empty
    };
    testScript = { nodes, ... }: ''
      print("It should not error, but errors...")
    '';
  }
  ```

### Expected behavior
Should not error.

### Screenshots
![image](https://github.com/user-attachments/assets/064e9234-6474-4578-98ba-6d766975e715)

### Additional context


### Notify maintainers

?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343287
