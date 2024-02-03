From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable MS-compatible secure boot with OVMF
Date: Sat, 03 Feb 2024 08:14:19 +0000
Message-ID: <284874.c1925208429@nixpkgs.nixlore.dev>
In-Reply-To: <284874@nixpkgs.nixlore.dev>
References: <284874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284874#issuecomment-1925208429
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand your request. What hangs? What is broken that needs to be fixed?

@shlevy I think @baloo means that e.g. this nixos test will hang, is that right?

```nix
nixosTest {
  name = "foo";
  nodes.machine.virtualisation = {
    useEFIBoot = true;
    efi.OVMF = OVMF.override { secureBoot = true; systemManagementModeRequired = true; };
  };
  testScript = ''
    machine.wait_for_unit("default.target")
  '';
}
```
