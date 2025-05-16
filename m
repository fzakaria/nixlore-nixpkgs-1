From: "PD-JMe" <PD-JMe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/grafana: dashboard provisioning provider YAML file not generated in v12
Date: Fri, 16 May 2025 01:30:51 +0000
Message-ID: <407496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407496
X-GitHub-Login: PD-JMe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Grafana v12: Dashboard Provisioning Not Working - Provider YAML File Not Generated
Description
The NixOS Grafana module's dashboard provisioning functionality is not working correctly with Grafana v12. The module is correctly creating dashboard JSON files but fails to generate the required provider YAML file that Grafana expects to find in its provisioning directory.

### Steps to reproduce

1. Configure Grafana with dashboard provisioning:

services.grafana = {
  enable = true;
  provision = {
    enable = true;
    dashboards = {
      settings = {
        apiVersion = 1;
        providers = [
          {
            name = "default";
            type = "file";
            disableDeletion = false;
            allowUiUpdates = true;
            options = {
              path = pkgs.runCommand "grafana-dashboards" {} ''
                mkdir -p $out
                # Copy dashboard files...
              '';
              foldersFromFilesStructure = true;
            };
          }
        ];
      };
    };
  };
};
Build and run the system
Check for dashboard files in the Nix store path - they exist
Check for provider YAML file in /var/lib/grafana/provisioning/dashboards/
it does not exist
Note Grafana logs showing successful provisioning startup but no dashboards loaded Expected Behavior The dashboard provisioning system should:
Generate dashboard JSON files (currently working)
Generate a provider YAML file in /var/lib/grafana/provisioning/dashboards/ that points to the dashboard files location
Grafana should find and load the dashboards Actual Behavior The dashboard provisioning system:
Generates dashboard JSON files correctly
Does not generate the required provider YAML file
Grafana starts successfully but shows no dashboards
Manually creating the provider YAML file resolves the issue Debugging Information When manually creating the provider YAML file as follows, dashboards are successfully loaded:
sudo -u grafana bash -c 'cat > /var/lib/grafana/provisioning/dashboards/default.yaml << EOF
apiVersion: 1
providers:
  - name: "default"
    orgId: 1
    folder: ""
    type: file
    disableDeletion: false
    updateIntervalSeconds: 10
    allowUiUpdates: true
    options:
      path: /var/lib/grafana/provisioning/dashboards
EOF'
After creating this file and restarting Grafana, dashboards appear correctly.
Technical Details
* In Grafana v12, dashboard provisioning requires a YAML provider file in the /var/lib/grafana/provisioning/dashboards/ directory
* This file tells Grafana where to find dashboard JSON files
* The current module appears to correctly set up Grafana's configuration but doesn't generate this required file
Proposed Fix
The module should be updated to generate the provider YAML file in the correct location. Here's a possible fix:

# In the Grafana module, add code to generate the provider YAML file
environment.etc."grafana/provisioning/dashboards/default.yaml" = mkIf (config.services.grafana.provision.enable && config.services.grafana.provision.dashboards.settings != {}) {
  source = pkgs.writeText "grafana-dashboard-provider.yaml"
    (builtins.toJSON config.services.grafana.provision.dashboards.settings);
  mode = "0644";
  user = "grafana";
  group = "grafana";
};
Affected Versions
* NixOS: 25.05 unstable branch
* Grafana: v12.0.0
* Grafana module from nixpkgs: latest unstable
Additional Notes
This issue likely affects anyone using Grafana v12 with dashboard provisioning. It's possible this worked in earlier Grafana versions but was broken by changes in the v12 provisioning system.
Expected behavior was Grafana module should generate a provider YAML file in /var/lib/grafana/provisioning/dashboards/ based on the dashboard provisioning configuration. This file should point to the location of dashboard JSON files, allowing Grafana to automatically discover and load these dashboards into the UI without manual intervention.

### Expected behaviour

The Grafana module should generate a provider YAML file in /var/lib/grafana/provisioning/dashboards/ based on the dashboard provisioning configuration. This file should point to the location of dashboard JSON files, allowing Grafana to automatically discover and load these dashboards into the UI without manual intervention.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- NixOS: 25.05pre-git (Warbler)
- Nix: 2.24.11
- Grafana: 12.0.0
- Running in: NixOS VM environment

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/407496
