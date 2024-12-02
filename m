From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Oterm 0.6.1: blank output from AI
Date: Mon, 02 Dec 2024 07:07:14 +0000
Message-ID: <360992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360992
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I've installed llama3.2 in Ollama, and when I use it in Oterm and converse with the AI, my input gets received, but sometimes I receive a "blank output", or sometimes

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install llama3.2 via ollama; install Oterm
2. Start a new chat
3. Sent input
4. Output will sometimes come back, or otherwise, blank responses, long and delayed responses will eventually appear, and etc.

## Expected behavior

## Screenshots

[Screencast_20241201_225735.webm](https://github.com/user-attachments/assets/8d378c13-192a-4d21-8b7b-a7294ddaacca)

[Screencast_20241201_230023.webm](https://github.com/user-attachments/assets/84bee83d-369d-43b7-94b0-4235b99fdfd2)

## Additional context
System specs:
Channel: nixos 24.11 stable
GTX 1050m
16GB ddr4 ram
i7 7700-HQ

I'm using a `specialization` configuration for Ollama that uses either an nvidia or amd gpus. I'm not sure if my config affects the output, but this is what is in my nix config file:
```
#GPU configurations

  # Enable OpenGL & Vulkan
  hardware.opengl = {
    enable = true;
#    driSupport = true;
#    driSupport32Bit = true;
  };

specialisation = {
	nvidia-gpu.configuration = {
	system.nixos.tags = [ "nvidia-gpu" ];
	#Enable video drivers ([ "nvidia" ] or [ "amdgpu" ]) (non-Hybrid)
		services.xserver.videoDrivers = ["nvidia"];
		 hardware.nvidia = {

		    # Modesetting is needed for most Wayland compositors
		    modesetting.enable = true;

		    # Nvidia power management. Experimental, and can cause sleep/suspend to fail.
		    powerManagement.enable = false;
		    # Fine-grained power management. Turns off GPU when not in use.
		    # Experimental and only works on modern Nvidia GPUs (Turing or newer).
		    powerManagement.finegrained = false;

		    # Use the NVidia open source kernel module (not to be confused with the
		    # independent third-party "nouveau" open source driver).
		    # Support is limited to the Turing and later architectures. Full list of
		    # supported GPUs is at:
		    # https://github.com/NVIDIA/open-gpu-kernel-modules#compatible-gpus
		    # Only available from driver 515.43.04+
		    # Do not disable this unless your GPU is unsupported or if you have a good reason to.
		    open = false;

		    # Enable the Nvidia settings menu,
			# accessible via `nvidia-settings`.
		    nvidiaSettings = true;

		    # Optionally, you may need to select the appropriate driver version for your specific GPU.
#		    package = config.boot.kernelPackages.nvidiaPackages.stable; # stable

		    package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
		      version = "555.58.02";
		      sha256_64bit = "sha256-xctt4TPRlOJ6r5S54h5W6PT6/3Zy2R4ASNFPu8TSHKM=";
		      sha256_aarch64 = "sha256-wb20isMrRg8PeQBU96lWJzBMkjfySAUaqt4EgZnhyF8=";
		      openSha256 = "sha256-8hyRiGB+m2hL3c9MDA/Pon+Xl6E788MZ50WrrAGUVuY=";
		      settingsSha256 = "sha256-ZpuVZybW6CFN/gz9rx+UJvQ715FZnAOYfHn5jt5Z2C8=";
		      persistencedSha256 = "sha256-a1D7ZZmcKFWfPjjH1REqPM5j/YLWKnbkP9qfRyIyxAw=";
		    };

			forceFullCompositionPipeline = true;

		#Option A: Off-load
		prime = {
			offload = {
				enable = true;
				enableOffloadCmd = true;
			};
			# Make sure to use the correct Bus ID values for your system!
			intelBusId = "PCI:0:2:0";
			nvidiaBusId = "PCI:01:00:0";
				};


		#Option B: Sync
		#    prime = {
		#       sync.enable = true;

		       # Bus ID of the NVIDIA GPU. You can find it using lspci, either under 3D or VGA
		#       nvidiaBusId = "PCI:01:00:0";

		       # Bus ID of the Intel GPU. You can find it using lspci, either under 3D or VGA
		#       intelBusId = "PCI:00:02:0";
		#     };

		};

	#Ollama config
		services.ollama.acceleration = "cuda"; # Or "rocm"
	};

	amd-gpu.configuration = {
		system.nixos.tags = ["amd-gpu"];
				#Enable video drivers (["nvidia"] or ["amdgpu"]) (non-Hybrid)
				services.xserver.videoDrivers = ["amdgpu"];

				#AMD GPU config
				boot.initrd.kernelModules = [ "amdgpu" ];

				#systemd.tmpfiles.rules = [
				#    "L+    /opt/rocm/hip   -    -    -     -    ${pkgs.hip}"
				#  ];

				hardware.opengl.extraPackages = with pkgs; [
#					rocm-opencl-icd
#					rocm-opencl-runtime
					amdvlk
					];


				# For 32 bit applications
				#hardware.opengl.driSupport32Bit = true;

				# For 32 bit applications
				# Only available on unstable
				#hardware.opengl.extraPackages32 = with pkgs; [
				#  driversi686Linux.amdvlk
				#];

		#Ollama config
			services.ollama.acceleration = "rocm"; # Or "rocm" or "cuda"
			};
};
```
and
```
# enable Ollama
services.ollama = {
  #package = pkgs.unstable.ollama; # Uncomment if you want to use the unstable channel, see https://fictionbecomesfact.com/nixos-unstable-channel
	enable = true;
#	acceleration = "rocm"; # "cuda" Or "rocm"
    #environmentVariables = { # I haven't been able to get this to work myself yet, but I'm sharing it for the sake of completeness
    # HOME = "/home/ollama";
    # OLLAMA_MODELS = "/home/ollama/models";
    # OLLAMA_HOST = "0.0.0.0:11434"; # Make Ollama accesible outside of localhost
    # OLLAMA_ORIGINS = "http://localhost:8080,http://192.168.0.10:*"; # Allow access, otherwise Ollama returns 403 forbidden due to CORS
  #};
};
```
## Metadata

## Notify maintainers
@suhr

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360992
