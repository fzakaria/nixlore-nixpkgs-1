From: "AureliusGemini" <AureliusGemini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_tailscale_1.82.5_=E2=86=92_1.84.0?=
Date: Sun, 25 May 2025 17:56:33 +0000
Message-ID: <410872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410872
X-GitHub-Login: AureliusGemini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

tailscale

### Upstream version

1.82.5

### Nixpkgs version

063f43f2

### Changelog

https://tailscale.com/changelog

### Additional context

[May 20, 2025](https://tailscale.com/changelog#2025-05-21)
Tailscale v1.84.0
[Update instructions](https://tailscale.com/kb/1067/update/)
All platforms

    The --reason flag is added to the [tailscale down](https://tailscale.com/kb/1080/cli#down) command.
    [ReconnectAfter](https://tailscale.com/kb/1315/mdm-keys#set-a-reconnection-timer) policy setting, which configures the maximum period of time between a user disconnecting Tailscale and the client automatically reconnecting.
    [Tailscale CLI](https://tailscale.com/kb/1080/cli) commands throw an error if multiple of the same flag are detected.
    Network connectivity issues when creating a new profile or switching profiles while using an exit node.

Linux

    DNS-over-TCP fallback works correctly with upstream servers reachable only via the tailnet.

Windows

    [AlwaysOn.Enabled](https://tailscale.com/kb/1315/mdm-keys#set-tailscale-to-always-be-connected) and [AlwaysOn.OverrideWithReason](https://tailscale.com/kb/1315/mdm-keys#set-a-required-reason-for-disconnection) policy settings, which enable and configure a Tailscale client mode where the client stays connected at all times, unless an exception applies.
    When Always On mode is enabled, Tailscale connects as soon as a user signs in to the device and stays connected, regardless of whether the GUI is running. This enables access to tailnet resources, such as network-mapped drives, earlier in the sign-in process, and can also be used on headless Windows environments.
    [EnableDNSRegistration](https://tailscale.com/kb/1315/mdm-keys#force-tailscale-ip-registration-in-active-directory) policy setting, which configures whether Tailscale IP addresses should be registered with Active Directory DNS.
    The Tailscale GUI starts for all signed-in users when the client is installed.
    DNS-over-TCP fallback works correctly with upstream servers reachable only via the tailnet.
    Issue where the Tailscale GUI would not start if the client was installed via Group Policy or mobile device management (MDM) while a user was already signed in.
    Issue where the Tailscale GUI did not auto-start after a client update.

macOS

    [AlwaysOn.Enabled](https://tailscale.com/kb/1315/mdm-keys#set-tailscale-to-always-be-connected) and [AlwaysOn.OverrideWithReason](https://tailscale.com/kb/1315/mdm-keys#set-a-required-reason-for-disconnection) policy settings, which enable and configure a Tailscale client mode where the client stays connected at all times, unless an exception applies.
    ForceEnabled policy setting is deprecated in favor of the AlwaysOn policy setting.
    DNS-over-TCP fallback works correctly with upstream servers reachable only via the tailnet.
    Tailscale automatically recreates and/or reactivates its VPN configuration on start.
    Occasional crash in client during engine updates.
    [Taildrop](https://tailscale.com/kb/1106/taildrop) share sheet displays the correct error page when the tunnel is not connected.
    Hostname detection is improved in macOS clients running on macOS v15.x.
    Client (GUI) logs are properly captured and recorded in bug reports.

iOS

    [AlwaysOn.Enabled](https://tailscale.com/kb/1315/mdm-keys#set-tailscale-to-always-be-connected) and [AlwaysOn.OverrideWithReason](https://tailscale.com/kb/1315/mdm-keys#set-a-required-reason-for-disconnection) policy settings, which enable and configure a Tailscale client mode where the client stays connected at all times, unless an exception applies.
    ForceEnabled policy setting is deprecated in favor of the AlwaysOn policy setting.
    [Taildrop](https://tailscale.com/kb/1106/taildrop) share sheet displays the correct error page when the tunnel is not connected.
    Tailscale automatically recreates and/or reactivates its VPN configuration on start.
    Client (GUI) logs are properly captured and recorded in bug reports.
    Occasional crash in client during engine updates.

tvOS

    Tailscale automatically recreates and/or reactivates its VPN configuration on start.
    Client (GUI) logs are properly captured and recorded in bug reports.
    Occasional crash in client during engine updates.

Android

    Issue where Tailscale was disconnecting after excluding apps via split tunneling.

---

[May 22, 2025](https://tailscale.com/changelog#2025-05-23)
Tailscale Docker image v1.84.0

A new release of the [Tailscale Docker image](https://tailscale.com/kb/1282/docker) is available. You can download it from [Docker Hub](https://hub.docker.com/r/tailscale/tailscale) or from our [GitHub packages repository](https://github.com/tailscale/tailscale/pkgs/container/tailscale).

Note: This version contains no changes except for library updates.
Tailscale Kubernetes operator v1.84.0

A new release of the [Tailscale Kubernetes operator](https://tailscale.com/kb/1236/kubernetes-operator) is available. For guidance on installing and updating, refer to our [installation instructions](https://tailscale.com/kb/1236/kubernetes-operator#installation).

    Tailscale [Ingress](https://tailscale.com/kb/1439/kubernetes-operator-cluster-ingress#ingress-resource) resource supports high availability (HA) mode and multiplexing by using a ProxyGroup. You can expose an Ingress resource to a tailnet by using multiple active proxy replicas (Pods). You can multiplex multiple Ingress resources on the same set of proxy Pods.

    Tailscale Kubernetes Services support HA mode and multiplexing. You can expose a cluster app to a tailnet by using multiple active network layer proxy Pods to help prevent downtime. You can expose multiple apps to a tailnet on the same set of proxy Pods.

    Tailscale Ingress supports exposing applications deployed across multiple clusters (multi-cluster Ingress) to the tailnet.

    Pods deployed for a Recorder resource can use AWS IAM Roles for Service Accounts (IRSA) instead of static Amazon S3 credentials by configuring the created ServiceAccount object's name and annotations.

    Tailscale Kubernetes Services support exposing to tailnet applications that are deployed across multiple clusters (multi-cluster Service).

    Tailscale Kubernetes operator needs to watch EndpointSlice objects at cluster scope, to ensure failover for multi-cluster Service and Ingress resources in cases where there are no healthy backends in one of the clusters.

    The Kubernetes Operator will default any path left unset on an Ingress resource to the / path.

[Tailscale tsrecorder](https://tailscale.com/kb/1246/tailscale-ssh-session-recording) v1.84.0

A new release of the Tailscale tsrecorder is available. You can download it from [Docker Hub](https://hub.docker.com/r/tailscale/tsrecorder/tags).

Note: This version contains no changes except for library updates.

### Notify maintainers

@martinbaillie  @06kellyjac @mfrw @pyrox0


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410872
