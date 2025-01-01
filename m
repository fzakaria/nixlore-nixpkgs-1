From: "bstanderline" <bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/osquery: Fails to start
Date: Wed, 01 Jan 2025 14:47:09 +0000
Message-ID: <369765.c2567036704@nixpkgs.nixlore.dev>
In-Reply-To: <369765@nixpkgs.nixlore.dev>
References: <369765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369765#issuecomment-2567036704
X-GitHub-Login: bstanderline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is because the module sets LogsDirectory in the systemd unit to an absolute path rather than relative to `/var/log`.
According to the systemd docs: 'The specified directory names must be relative, and may not include "..".'
and the LogsDirectory should be relative to /var/log/
Therefore, the module needs to be modified to strip /var/log/ from the cfg.flags.logger_path
The same applies to StateDirectory

Relevant logs:
`[...] systemd[1]: /etc/systemd/system/osqueryd.service:10: LogsDirectory= path is absolute, ignoring: /var/log/osquery`
`[...] systemd[1]: /etc/systemd/system/osqueryd.service:13: StateDirectory= path is absolute, ignoring: /var/lib/osquery`
