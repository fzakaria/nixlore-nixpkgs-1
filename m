From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: harden systemd unit, add more options.
Date: Mon, 28 Oct 2024 15:19:21 +0000
Message-ID: <350737.c2441887894@nixpkgs.nixlore.dev>
In-Reply-To: <350737@nixpkgs.nixlore.dev>
References: <350737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350737#issuecomment-2441887894
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there actually any option that is currently supported by Prometheus but not by VM, so that there is actually a reason in having two files?

@Shawn8901 I wrote a small script to calculate it, and the results are as follows:
```
supported only by victoriametrics:
{'consulagent_sd_config', 'yandexcloud_sd_config'}
================================================================================
supported only by prometheus:
{'ionos_sd_config',
 'lightsail_sd_config',
 'linode_sd_config',
 'marathon_sd_config',
 'nerve_sd_config',
 'scaleway_sd_config',
 'serverset_sd_config',
 'triton_sd_config',
 'uyuni_sd_config'}
```
Here is the code:
```python3
from pprint import pprint

# https://docs.victoriametrics.com/sd_configs/
victoriametrics_sd = """
azure_sd_configs
consul_sd_configs
consulagent_sd_configs
digitalocean_sd_configs
dns_sd_configs
docker_sd_configs
dockerswarm_sd_configs
ec2_sd_configs
eureka_sd_configs
file_sd_configs
gce_sd_configs
hetzner_sd_configs
http_sd_configs
kubernetes_sd_configs
kuma_sd_configs
nomad_sd_configs
openstack_sd_configs
ovhcloud_sd_configs
puppetdb_sd_configs
static_configs
vultr_sd_configs
yandexcloud_sd_configs
"""

# https://prometheus.io/docs/prometheus/latest/configuration/configuration/
prometheus_sd = """
<azure_sd_config>
<consul_sd_config>
<digitalocean_sd_config>
<docker_sd_config>
<dockerswarm_sd_config>
<dns_sd_config>
<ec2_sd_config>
<openstack_sd_config>
<ovhcloud_sd_config>
<puppetdb_sd_config>
<file_sd_config>
<gce_sd_config>
<hetzner_sd_config>
<http_sd_config>
<ionos_sd_config>
<kubernetes_sd_config>
<kuma_sd_config>
<lightsail_sd_config>
<linode_sd_config>
<marathon_sd_config>
<nerve_sd_config>
<nomad_sd_config>
<serverset_sd_config>
<triton_sd_config>
<eureka_sd_config>
<scaleway_sd_config>
<uyuni_sd_config>
<vultr_sd_config>
<static_config>
"""

victoriametrics_sd = set(victoriametrics_sd.replace(" ", "").replace("configs", "config").splitlines())
prometheus_sd = set(
    prometheus_sd.replace("<", "").replace(">", "").replace(" ", "").splitlines()
)


pprint("supported only by victoriametrics:")
pprint(victoriametrics_sd - prometheus_sd)
pprint("=" * 80)
pprint("supported only by prometheus:")
pprint(prometheus_sd - victoriametrics_sd)
```
Additionally, according to [Unsupported Prometheus config sections - VictoriaMetircs Docs](https://docs.victoriametrics.com/vmagent/#unsupported-prometheus-config-sections), vmagent doesn't support `refresh_interval` option at service discovery sections.

So it appears that directly reusing Prometheus's promTypes definitions is problematic.

---
Another option is that we can align with the design of vmagent and directly use pkgs.formats.json to define the Prometheus configuration, like this:

https://github.com/NixOS/nixpkgs/blob/4e292f24110941e6e216870a7d6fb0cb66e28ecc/nixos/modules/services/monitoring/vmagent.nix#L43-L48
