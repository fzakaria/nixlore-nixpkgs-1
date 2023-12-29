From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencomposite: unstable-2023-09-11 -> unstable-2023-12-28
Date: Fri, 29 Dec 2023 14:18:24 +0000
Message-ID: <274529.c1872124471@nixpkgs.nixlore.dev>
In-Reply-To: <274529@nixpkgs.nixlore.dev>
References: <274529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274529#issuecomment-1872124471
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't seem to get either before or after to work with Steam to test this

After some testing, I can confirm this problem. I tried to get a backtrace, and it seems to occur in Monado, specifically in some Vulkan code:
```gdb
#0  0x0000000000000000 in ?? ()
#1  0x00007fffe82d4dce in vk_name_object (vk=vk@entry=0x9d81c8, type=type@entry=VK_OBJECT_TYPE_COMMAND_POOL, object=<optimized out>, 
    name=name@entry=0x7fffe8323fa0 "client_vk_compositor command pool") at /build/source/src/xrt/auxiliary/vk/vk_debug.c:38
#2  0x00007fffe82cfe9c in client_vk_compositor_create (xcn=<optimized out>, instance=0x69bca0, 
    getProc=0x7fffe842d7b0 <vkGetInstanceProcAddr>, physicalDevice=0x678a90, device=0x706800, 
    external_fence_fd_enabled=external_fence_fd_enabled@entry=true, external_semaphore_fd_enabled=true, timeline_semaphore_enabled=false, 
    debug_utils_enabled=true, renderdoc_enabled=false, queueFamilyIndex=0, queueIndex=0)
    at /build/source/src/xrt/compositor/client/comp_vk_client.c:862
#3  0x00007fffe82cd9bf in xrt_gfx_vk_provider_create (xcn=<optimized out>, instance=<optimized out>, 
    get_instance_proc_addr=<optimized out>, physical_device=<optimized out>, device=<optimized out>, 
    external_fence_fd_enabled=external_fence_fd_enabled@entry=true, external_semaphore_fd_enabled=true, timeline_semaphore_enabled=false, 
    debug_utils_enabled=true, renderdoc_enabled=false, queue_family_index=0, queue_index=0)
    at /build/source/src/xrt/compositor/client/comp_vk_glue.c:80
#4  0x00007fffe82b3b10 in oxr_session_populate_vk (log=log@entry=0x7fffffff0040, sys=sys@entry=0x69b220, next=next@entry=0x612458, 
    sess=sess@entry=0x7cb010) at /build/source/src/xrt/state_trackers/oxr/oxr_session_gfx_vk.c:129
#5  0x00007fffe82aea2e in oxr_session_create_impl (out_session=0x7ffffffeffc8, xsi=0x7ffffffeffd0, createInfo=0x7fffffff0150, sys=0x69b220, 
    log=0x7fffffff0040) at /build/source/src/xrt/state_trackers/oxr/oxr_session.c:848
```
So perhaps some Mesa update broke this for us?
