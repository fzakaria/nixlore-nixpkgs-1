From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Fri, 05 Apr 2024 07:11:16 +0000
Message-ID: <298757.r1982148088@nixpkgs.nixlore.dev>
In-Reply-To: <298757@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757#pullrequestreview-1982148088
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks again! After having some hours of sleep, I looked at the changes again and they look good to me. Furthermore, I have tested building all packages and checked what happened when trying to build one of the now aliased packages. Looks good to me!

```
$ git rev-parse HEAD
559497dbb9ac3e5e3d7b4d7af2aca03155c559d5

$ nix-build -A nagiosPlugins
/nix/store/g7ry2rgiihhrjas9nma9gzxm2rc04r45-check_esxi_hardware-20221230
/nix/store/4xl1pkp3q6f2fj4j52ycgn45ixc7np8k-check_mssql_health-2.6.4.15
/nix/store/g4nmm8qv9q5dqgz6n0s57qdh4jsbxrkr-check_nwc_health-7.10.0.6
/nix/store/0dh1fbyl2y83wkcjgwgzx7l3513qnc2b-check_openvpn-0.0.1
/nix/store/ipksi0529nj4na81bpaxcax4akla7lis-check_smartmon-1.0.1
/nix/store/dd1gqs8fxavi6vdkyv3vg52g51b83j4c-check_ssl_cert-2.81.0
/nix/store/rrcnlcxm17c0j00m2cw703214ns0dvpd-check_systemd-4.1.0
/nix/store/kn1a4bc9sr0af2xqnc56m23hlbzxdwll-check_ups_health-2.8.3.3
/nix/store/xx6ybjx2lfvab0hmdjm5pkwcaccbkxcw-check_uptime-unstable-2016-11-12
/nix/store/b6svpmx5j9x9ww7hi34b8590nn093k4x-check_wmi_plus-1.65
/nix/store/yvg8qzjky77rg33jzjgxgaf5xn1z8pi0-check_zfs-2.0

$ nix-build -A monitoring-plugins
/nix/store/ks6afw75qpa156pv7sdkczfwx4bgydh0-monitoring-plugins-2.3.5

$ for i in check_smartmon check_systemd check_zfs check-esxi-hardware check-mssql-health check-nwc-health check-openvpn check-ups-health check-uptime check-wmiplus checkSSLCert; do nix-build -A "$i"; done
trace: warning: 'check_smartmon' has been renamed to 'nagiosPlugins.check_smartmon'
/nix/store/ipksi0529nj4na81bpaxcax4akla7lis-check_smartmon-1.0.1
trace: warning: 'check_systemd' has been renamed to 'nagiosPlugins.check_systemd'
/nix/store/rrcnlcxm17c0j00m2cw703214ns0dvpd-check_systemd-4.1.0
trace: warning: 'check_zfs' has been renamed to 'nagiosPlugins.check_zfs'
/nix/store/yvg8qzjky77rg33jzjgxgaf5xn1z8pi0-check_zfs-2.0
trace: warning: 'check-esxi-hardware' has been renamed to 'nagiosPlugins.check_esxi_hardware'
/nix/store/g7ry2rgiihhrjas9nma9gzxm2rc04r45-check_esxi_hardware-20221230
trace: warning: 'check-mssql-health' has been renamed to 'nagiosPlugins.check_mssql_health'
/nix/store/4xl1pkp3q6f2fj4j52ycgn45ixc7np8k-check_mssql_health-2.6.4.15
trace: warning: 'check-nwc-health' has been renamed to 'nagiosPlugins.check_nwc_health'
/nix/store/g4nmm8qv9q5dqgz6n0s57qdh4jsbxrkr-check_nwc_health-7.10.0.6
trace: warning: 'check-openvpn' has been renamed to 'nagiosPlugins.check_openvpn'
/nix/store/0dh1fbyl2y83wkcjgwgzx7l3513qnc2b-check_openvpn-0.0.1
trace: warning: 'check-ups-health' has been renamed to 'nagiosPlugins.check_ups_health'
/nix/store/kn1a4bc9sr0af2xqnc56m23hlbzxdwll-check_ups_health-2.8.3.3
trace: warning: 'check-uptime' has been renamed to 'nagiosPlugins.check_uptime'
/nix/store/xx6ybjx2lfvab0hmdjm5pkwcaccbkxcw-check_uptime-unstable-2016-11-12
trace: warning: 'check-wmiplus' has been renamed to 'nagiosPlugins.check_wmi_plus'
/nix/store/b6svpmx5j9x9ww7hi34b8590nn093k4x-check_wmi_plus-1.65
trace: warning: 'checkSSLCert' has been renamed to 'nagiosPlugins.check_ssl_cert'
/nix/store/dd1gqs8fxavi6vdkyv3vg52g51b83j4c-check_ssl_cert-2.81.0
```

Reviewed-by: oxzi <oxzi@users.noreply.github.com>
