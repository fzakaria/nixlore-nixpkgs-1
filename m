From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation/amazon-init: userData script depends on multi-user.target but is also wanted by multi-user.target
Date: Tue, 13 May 2025 12:16:26 +0000
Message-ID: <406738.c2876272034@nixpkgs.nixlore.dev>
In-Reply-To: <406738@nixpkgs.nixlore.dev>
References: <406738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406738#issuecomment-2876272034
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The device name that you provide in your ec2 instance definition in terraform is the name of the device as it shows up in `/dev` due to us shipping  the udev rules from https://github.com/amazonlinux/amazon-ec2-utils/blob/main/70-ec2-nvme-devices.rules

e.g. if you have an instance with:

```
                    "BlockDeviceMappings": [
                        {
                            "DeviceName": "/dev/xvda",
                            "Ebs": {
                                "AttachTime": "2025-05-13T12:06:58+00:00",
                                "DeleteOnTermination": true,
                                "Status": "attached",
                                "VolumeId": "vol-01edacb92d2509062"
                            }
                        },
                        {
                            "DeviceName": "/dev/sdb",
                            "Ebs": {
                                "AttachTime": "2025-05-13T12:06:58+00:00",
                                "DeleteOnTermination": false,
                                "Status": "attached",
                                "VolumeId": "vol-0a9d6f7be2a4828eb"
                            }
                        }
                    ],
```

then you'll get a device `/dev/sdb` on the instance:

```
# ls -la /dev/sdb
lrwxrwxrwx 1 root root 7 May 13 12:07 /dev/sdb -> nvme1n1
```


And then you can simply put  

```
fileSystems."/mnt/mypath".device = "/dev/sdb";
```

in your NixOS config.

no need to manually mount things in a script or to do complex orderings. This should just work as far as I'm aware.
