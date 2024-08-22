From: "MunsMan" <MunsMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud adminPassFile
Date: Thu, 22 Aug 2024 08:50:22 +0000
Message-ID: <336415.c2304124075@nixpkgs.nixlore.dev>
In-Reply-To: <336415@nixpkgs.nixlore.dev>
References: <336415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336415#issuecomment-2304124075
X-GitHub-Login: MunsMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that `${value}` might need some quotes as well. I just found this [PR](https://github.com/nextcloud/ansible-collection-nextcloud-admin/pull/20), which describes the quotation off occ commands. It might be, that many special characters need to be escaped. In the Nextcloud [docs](https://docs.nextcloud.com/server/latest/admin_manual/installation/command_line_installation.html) are no mention, of special password formats.
From the logs, it looks like that the occ install command is not escaped properly because in the end, Nextcloud can't be installed.
